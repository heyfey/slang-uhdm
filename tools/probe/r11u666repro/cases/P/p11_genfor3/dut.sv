package pkg;
  parameter logic [1:0] P = {1'b1, 1'b0};
endpackage
module top (output logic a [3]);
  function automatic logic get_first(logic [1:0] x);
    return x[1];
  endfunction
  for (genvar k = 0; k < 3; k++) begin : g
    assign a[k] = get_first(pkg::P);
  end
endmodule
