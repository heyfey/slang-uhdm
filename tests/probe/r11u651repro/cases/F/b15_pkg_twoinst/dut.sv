package pk;
  function automatic int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
endpackage
module sub(output logic [31:0] o);
  localparam int unsigned P = pk::fw(1);
  assign o = P;
endmodule
module top(output logic [31:0] o1, o2);
  sub a(o1);
  sub b(o2);
endmodule
