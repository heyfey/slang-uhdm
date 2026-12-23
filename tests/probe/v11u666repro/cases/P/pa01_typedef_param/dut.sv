package pkg;
  typedef logic [1:0] t2;
  parameter t2 P = 2'b10;
endpackage
module top (output logic a);
  function automatic logic get_first(logic [1:0] x);
    return x[1];
  endfunction
  assign a = get_first(pkg::P);
endmodule
