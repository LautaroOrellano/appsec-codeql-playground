/**
 * @name Command injection via user input
 * @kind problem
 * @severity error
 * @id java/command-injection-demo
 */

import java
import semmle.code.java.dataflow.TaintTracking

module DemoConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) {
    exists(MethodCall m |
      m.getMethod().hasName("readLine") and
      source.asExpr() = m
    )
  }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall m |
      m.getMethod().hasName("exec") and
      sink.asExpr() = m.getArgument(0)
    )
  }
}

module DemoFlow = TaintTracking::Global<DemoConfig>;

from DataFlow::Node src, DataFlow::Node snk
where DemoFlow::flow(src, snk)
select snk, "User input flows into exec() from $@", src, "this source"