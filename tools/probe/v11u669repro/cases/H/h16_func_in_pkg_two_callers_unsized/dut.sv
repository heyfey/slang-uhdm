package fp;
  function automatic int clog(int n); int r = 0; while ((1 << r) < n) r++; return r; endfunction
endpackage
module w #(parameter int D = 5) (output logic [fp::clog(D):0] y);
  assign y = '1;
endmodule
module dut (output logic [3:0] y0, output logic [4:0] y1);
  w #(.D(9)) a (.y(y0));
  w #(.D(17)) b (.y(y1));
endmodule
