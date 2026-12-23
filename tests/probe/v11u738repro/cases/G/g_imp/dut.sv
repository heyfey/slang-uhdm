package q;
  typedef enum logic [3:0] { QA = 4'h6, QB = 4'h9 } q_t;
endpackage
package p;
  import q::*;
  typedef enum logic [3:0] { A = 4'h6, B = 4'h9 } e_t;
  parameter int W = 4;
  function automatic bit chk();
    bit unused_bit [((QA == ~QB) ? 1 : -1)];
    unused_bit = '{default: 1'b0};
    return 1'b0;
  endfunction
endpackage
module dut (output logic o);
  assign o = 1'b0;
endmodule
