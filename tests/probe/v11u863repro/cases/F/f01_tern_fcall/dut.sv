module mF_f01 (output logic [7:0] o);
  localparam C = 1;
  function automatic int f(int x); return x + 1; endfunction
  localparam P = f(2);
  logic [7:0] y;
  assign y = C ? P : 0;
  assign o = 8'd0;
endmodule
