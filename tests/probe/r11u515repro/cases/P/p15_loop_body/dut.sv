module dut(output logic [31:0] y);
  function [31:0] f(input [5:0] x);
    f = 1;
    repeat (x) f = 2 * f;
  endfunction
  localparam P = f(4);
  if (P != 0) begin : g_y
    assign y = 1;
  end
endmodule
