module top(output logic [31:0] o);
  function automatic int fw(int f);
    return f + 15;
  endfunction
  localparam logic [7:0] P = fw(1);
  assign o = P;
endmodule
