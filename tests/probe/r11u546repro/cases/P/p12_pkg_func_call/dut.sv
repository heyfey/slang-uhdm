package pkg;
  parameter logic [1:0] P = 2'b10;
  function automatic logic get_first(logic [1:0] x); return x[1]; endfunction
endpackage
module top(output a);
  assign a = pkg::get_first(pkg::P);
endmodule
