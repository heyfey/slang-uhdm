package pkg;
  parameter logic [1:0] P = 2'b10;
  parameter logic [1:0] Q = P;
endpackage
module top (output logic a);
  function automatic logic get_first(logic [1:0] x);
    return x[1];
  endfunction
  assign a = get_first(pkg::Q);
endmodule
