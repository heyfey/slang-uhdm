package pk;
  function automatic int pf();
    return $coverage_control(1, 2, 3, $root);
  endfunction
endpackage
class C;
  function int cf();
    return $coverage_get_max(1, 2, $root);
  endfunction
endclass
module top;
  int unsigned i, j, k;
  function automatic int mf();
    return $coverage_get(1, 2, $root);
  endfunction
  initial begin
    i = $coverage_control(1, 2, 3, $root);
    j = $coverage_control(1, 2, 3, top);
    k = mf() + pk::pf();
  end
endmodule
