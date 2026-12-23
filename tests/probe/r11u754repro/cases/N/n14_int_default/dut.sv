interface sel #(
  parameter type DATA_TYPE = int
);
  function automatic int pass(
    DATA_TYPE a
  );
    return 0;
  endfunction
endinterface
module top;
  sel u();
endmodule
