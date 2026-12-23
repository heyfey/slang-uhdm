// v11u550 F/fa11_two_tops_same_name
module gatea(w);
  function automatic integer bar(integer a);
    bar = a + 1;
  endfunction
  output integer w = bar(4);
endmodule
module gateb(w);
  function automatic logic [7:0] bar(integer a);
    bar = a + 2;
  endfunction
  output logic [7:0] w = bar(4);
endmodule
