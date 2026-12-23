module dut(input int a, output int y);
  function automatic int f(int x);
    var int vi;
    var logic [3:0] vl;
    begin
      var int vb;
      vb = x;
      vi = vb;
    end
    vl = vi;
    return vl;
  endfunction
  assign y = f(a);
endmodule
