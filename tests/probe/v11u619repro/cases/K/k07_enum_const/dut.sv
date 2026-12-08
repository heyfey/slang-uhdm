package pk;
  typedef enum logic [7:0] { A0 = 8'd3, A1 = 8'd7 } e_t;
  parameter logic [7:0] P = A1;
endpackage
module dut import pk::*; (input logic [7:0] a, output logic o);
  always_comb begin
    case (a)
      P: o = 1'b1;
      default: o = 1'b0;
    endcase
  end
endmodule
