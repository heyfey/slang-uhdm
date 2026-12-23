module top #(parameter P = 8'h3C)(input logic [7:0] a, output logic [7:0] o);
  localparam logic [7:0] LP = 8'h5A;
  function automatic logic [7:0] inc(input logic [7:0] x); return x + 8'h1; endfunction
  logic [7:0] m [0:1];
  assign m = '{default: $unsigned(8'h3)};
  assign o = m[0];
endmodule
