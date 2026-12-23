// pass 797: a package task written with an empty port list holds a typedef
package p;
  int q;
  task t();
    typedef bit [3:0] m_t;
    m_t v;
    v = 4'd3;
    q = v;
  endtask
endpackage
module top; endmodule
