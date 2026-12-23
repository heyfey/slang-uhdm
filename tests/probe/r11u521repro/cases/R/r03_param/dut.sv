module dut(output [31:0] q);
  function automatic integer depth(input integer n);
    integer r;
    begin
      if (n == 0) r = 0;
      else r = 1 + depth(n - 1);
      depth = r;
    end
  endfunction
  localparam D = depth(3);
  assign q = D;
endmodule
