package pk;
  parameter int unsigned A = 4;
endpackage
module dut #(parameter int unsigned B = 8) (output logic [31:0] o);
  function automatic int unsigned f(int unsigned x); return x; endfunction
  localparam int unsigned W = f(B / pk::A);
  assign o = W;
endmodule
