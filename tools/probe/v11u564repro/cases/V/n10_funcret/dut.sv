// pass 564 verifier grid V n10_funcret (§ typeOpNameTakesDeclTs564); README: tools/probe/v11u564repro/README.md
module dut(input logic [3:0] a, output logic [7:0] z);
  function automatic type(a) f(input logic [3:0] v);
    return v;
  endfunction
  assign z = 8'(f(a));
endmodule
