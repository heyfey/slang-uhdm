// v11u550 F/fa09_implicit_ret
module gate(w);
  function automatic bar(integer a);
    bar = a[0];
  endfunction
  output logic w = bar(5);
endmodule
