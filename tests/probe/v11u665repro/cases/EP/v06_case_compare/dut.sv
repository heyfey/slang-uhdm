module dut (input logic [3:0] i, output logic o);
  parameter S = 2;
  typedef enum logic [3:0] { C = S + 1, D } e_t;
  e_t e;
  assign e = e_t'(i);
  always_comb begin
    case (e) C: o = 1'b1; default: o = (e == D); endcase
  end
endmodule
