package pa;
  parameter int P = 3;
endpackage
module top;
  function automatic int fm(input int m = pa::P); return m; endfunction
endmodule
