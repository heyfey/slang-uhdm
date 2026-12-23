interface sel #(
  parameter int WIDTH = 8,
  parameter type DATA_TYPE = logic [WIDTH-1:0]
);
  function automatic int pass(
    DATA_TYPE a,
    DATA_TYPE [1:0] b
  );
    return 0;
  endfunction
endinterface
module top;
  sel #(.WIDTH(4)) u();
endmodule
