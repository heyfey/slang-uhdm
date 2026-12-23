package pkg;
  parameter logic [7:0] P = 8'hA5;
endpackage
module top (output logic a);
  function automatic logic pick(logic [7:0] x);
    return x[5];
  endfunction
  assign a = pick(pkg::P);
endmodule
