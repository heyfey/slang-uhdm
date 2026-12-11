module top(output logic [31:0] o);
  function automatic int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
  localparam int unsigned P = fw(1);
  wire [31:0] w = P;
  assign o = w;
endmodule
