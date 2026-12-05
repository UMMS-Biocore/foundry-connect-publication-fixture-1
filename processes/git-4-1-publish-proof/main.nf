$HOSTNAME = ""
params.outdir = 'results'  





process git_4_1_publish_proof {

publishDir params.outdir, mode: 'copy', saveAs: {filename -> if (filename =~ /ok.txt$/) "outputFileTxt/$filename"}

output:
 path "ok.txt"  ,emit:git_4_1_publish_proof_outputFileTxt 

"""
echo ok > ok.txt
"""
}


workflow {


git_4_1_publish_proof()
git_4_1_publish_proof_outputFileTxt = git_4_1_publish_proof.out.git_4_1_publish_proof_outputFileTxt


}

workflow.onComplete {
println "##Pipeline execution summary##"
println "---------------------------"
println "##Completed at: $workflow.complete"
println "##Duration: ${workflow.duration}"
println "##Success: ${workflow.success ? 'OK' : 'failed' }"
println "##Exit status: ${workflow.exitStatus}"
if (params.outdir?.toString()?.startsWith('s3://')) {
    try {
        file("${params.outdir}/.foundry/run-status.txt").text = "##Success: ${workflow.success ? 'OK' : 'failed'}\n##Exit status: ${workflow.exitStatus}\n##Completed at: ${workflow.complete}\n"
    } catch (Exception e) {
        println "WARN: could not write the run status file: ${e.message}"
    }
}
}
