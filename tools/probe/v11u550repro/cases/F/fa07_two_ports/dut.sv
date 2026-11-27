// v11u550 F/fa07_two_ports
module gate(w, x);
  function automatic integer bar(integer a);
    bar = a + 1;
  endfunction
  function automatic logic [15:0] baz(integer a);
    baz = a * 2;
  endfunction
  output integer w = bar(4);
  output logic [15:0] x = baz(5);
endmodule
