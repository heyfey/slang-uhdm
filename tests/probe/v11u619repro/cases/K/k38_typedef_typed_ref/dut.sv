package pk;
  typedef bit [31:0] f_t;
  parameter int N = 17;
  parameter f_t E = (1 << N);
  parameter f_t C = E + 2;
endpackage
module dut import pk::*; (input logic [31:0] a, output logic o);
  always_comb begin
    case (a)
      C: o = 1'b1;
      default: o = 1'b0;
    endcase
  end
endmodule
