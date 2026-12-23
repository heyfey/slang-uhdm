package pkg;
  parameter logic [1:0] P = 2'b10;
  parameter logic [1:0] R = 2'b01;
endpackage
module top (output logic a, output logic b);
  function automatic logic get_first(logic [1:0] x);
    return x[1];
  endfunction
  assign a = get_first(pkg::P);
  assign b = get_first(pkg::R);
endmodule
