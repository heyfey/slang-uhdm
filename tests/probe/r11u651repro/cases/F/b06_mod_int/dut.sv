module top(output logic [31:0] o);
  function automatic int fw(int f);
    return 16;
  endfunction
  localparam int P = fw(1);
  assign o = P;
endmodule
