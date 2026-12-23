package pkg;
  parameter logic [1:0] P = 2'b10;
endpackage
module leaf (output logic a);
  function automatic logic get_first(logic [1:0] x);
    return x[1];
  endfunction
  assign a = get_first(pkg::P);
endmodule
module mid (output logic a);
  leaf l (.a(a));
endmodule
module top (output logic a [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    mid m (.a(a[i]));
  end
endmodule
