package pk;
  localparam logic [7:0] Q = 8'h5;
  localparam int N = 1024;
  function automatic int fz(int x); return x + 1; endfunction
  parameter logic [7:0] P = (N > 3) ? 8'h7 : 8'h9;
endpackage
module dut import pk::*; (input logic [7:0] a, output logic o);
  always_comb begin
    case (a)
      P: o = 1'b1;
      default: o = 1'b0;
    endcase
  end
endmodule
