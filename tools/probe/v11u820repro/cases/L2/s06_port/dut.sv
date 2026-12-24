module sub (input logic [31:0] i, output logic [31:0] o);
  assign o = i;
endmodule
module top (output logic [31:0] o);
  function automatic integer f(integer v);
    return (v == 1) ? 1 : 2;
  endfunction
  sub u (.i(f(1)), .o(o));
endmodule
