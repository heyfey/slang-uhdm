interface sel #(
  parameter int WIDTH = 8,
  parameter type DATA_TYPE = logic [WIDTH-1:0]
);
  task automatic put(
    DATA_TYPE data
  );
  endtask
endinterface
module top;
  sel #(.WIDTH(4)) u();
endmodule
