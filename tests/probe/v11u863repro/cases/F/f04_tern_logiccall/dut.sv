module mF_f04 (output logic [7:0] o);
  localparam C = 1;
  function automatic logic [7:0] f(input logic [7:0] x); return x + 1; endfunction
  localparam P = f(2);
  logic [7:0] y;
  assign y = C ? P : 0;
  assign o = 8'd0;
endmodule
