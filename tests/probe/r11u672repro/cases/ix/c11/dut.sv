class C;
  int q[$];
  function bit f();
    return q.size[0];
  endfunction
endclass
module dut(output logic x);
  C c = new;
  always_comb x = c.f();
endmodule
