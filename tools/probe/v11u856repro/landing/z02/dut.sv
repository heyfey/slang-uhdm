module top(input logic clk, input logic [3:0] a, output logic [3:0] y);
  task tk;
    begin : inner
      #1;
      if (a[0]) disable inner;
      #1;
    end
  endtask
  always @(posedge clk) begin : outer
    for (int i = 0; i < 4; i++) begin : lp
      if (a[i]) disable lp;
      else if (a == 4'hf) disable outer;
      y[i] <= a[i];
    end
    fork
      tk;
    join_none
    disable fork;
    disable tk;
  end
endmodule
