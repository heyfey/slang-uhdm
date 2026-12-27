module m_net(output o);
  wire do;
  assign do = 1'b1;
  assign o = do;
endmodule
module m_var(output reg o);
  reg do;
  initial begin
    do = 1'b0;
    o = do;
  end
endmodule
module m_port(input do, output o);
  assign o = do;
endmodule
module m_param(output [3:0] o);
  parameter do = 4'd3;
  assign o = do;
endmodule
module sub(output o);
  assign o = 1'b1;
endmodule
module m_inst(output o);
  sub do(.o(o));
endmodule
module do(output o);
  assign o = 1'b1;
endmodule
module m_module(output o);
  do u(.o(o));
endmodule
module m_func(output o);
  function do;
    input a;
    do = a;
  endfunction
  assign o = do(1'b1);
endmodule
module m_task(output reg o);
  task do;
    output x;
    x = 1'b1;
  endtask
  initial do(o);
endmodule
module m_genvar(output [1:0] o);
  genvar do;
  generate
    for (do = 0; do < 2; do = do + 1) begin : g
      assign o[do] = 1'b1;
    end
  endgenerate
endmodule
module m_label(output reg o);
  initial begin : do
    o = 1'b1;
  end
endmodule
