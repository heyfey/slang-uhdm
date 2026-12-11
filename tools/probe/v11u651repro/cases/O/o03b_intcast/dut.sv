module top(output logic [31:0] o);
  function automatic int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
  localparam int unsigned P = int'(fw(1));
  assign o = P;
endmodule
