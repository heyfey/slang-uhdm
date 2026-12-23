module dut (input logic [7:0] d, output logic [7:0] q);
  function automatic int f(int x); return x + 1; endfunction
  localparam int H = f(2);
  if (H == 1) begin : g1
    assign q = d;
  end else begin : g2
    logic [7:0] b [H-1];
    assign b[0] = d;
    assign q = b[0];
  end
endmodule
