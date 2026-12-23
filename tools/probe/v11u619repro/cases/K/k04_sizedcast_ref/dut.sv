package pk;
  localparam int Q = 9;
  parameter logic [7:0] P = 8'(Q);
endpackage
module dut import pk::*; (input logic [7:0] a, output logic o);
  always_comb begin
    case (a)
      P: o = 1'b1;
      default: o = 1'b0;
    endcase
  end
endmodule
