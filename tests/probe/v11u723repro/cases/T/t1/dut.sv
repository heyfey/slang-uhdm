module dut (input logic [7:0] d, output logic [7:0] q);
  function automatic int f(int x); return x + 1; endfunction
  localparam int H = f(2);
  logic [7:0] b [H-1];
  assign b[0] = d;
  assign q = b[0];
endmodule
