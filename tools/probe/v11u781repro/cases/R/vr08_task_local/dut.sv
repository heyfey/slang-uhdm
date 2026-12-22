package up;
  class res #(type T=int);
  endclass
  class types;
    typedef res#(int) rq_t;
  endclass
  class comp;
    extern task run();
  endclass
  task comp::run();
    types::rq_t rq;
  endtask
endpackage
package bp;
  import up::*;
  class bc extends comp;
  endclass
endpackage
package cp;
  import up::*;
  import bp::*;
  int k;
endpackage
module top;
  import cp::*;
  bp::bc c;
  initial begin
    c = new;
    c.run();
  end
endmodule
