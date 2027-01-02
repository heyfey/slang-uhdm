module t;
  function automatic string foo(int i);
    return $sformatf("%0d", i);
  endfunction
  real r = 1.234;
  string bar = foo(1);
  localparam string pbar = foo(1);
endmodule
