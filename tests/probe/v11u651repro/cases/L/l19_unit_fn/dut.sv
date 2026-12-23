function automatic int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
module top(output logic [31:0] o);
  localparam int unsigned P = fw(1);
  assign o = P;
endmodule
