// find-exec.ql

/**
 * @id java/command-exec-runtime
 * @name Command execution detection
 * @description Detects calls to Runtime.exec
 * @kind problem
 * @severity warning
 */
 
import java

from MethodCall call
where call.getMethod().hasName("exec")
select call, "Command execution detected"