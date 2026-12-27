module m_net(output o);
  wire logic;
  assign logic = 1'b1;
  assign o = logic;
endmodule
module m_var(output reg o);
  reg logic;
  initial begin
    logic = 1'b0;
    o = logic;
  end
endmodule
module m_port(input logic, output o);
  assign o = logic;
endmodule
module m_param(output [3:0] o);
  parameter logic = 4'd3;
  assign o = logic;
endmodule
module sub(output o);
  assign o = 1'b1;
endmodule
module m_inst(output o);
  sub logic(.o(o));
endmodule
module logic(output o);
  assign o = 1'b1;
endmodule
module m_module(output o);
  logic u(.o(o));
endmodule
module m_func(output o);
  function logic;
    input a;
    logic = a;
  endfunction
  assign o = logic(1'b1);
endmodule
module m_task(output reg o);
  task logic;
    output x;
    x = 1'b1;
  endtask
  initial logic(o);
endmodule
module m_genvar(output [1:0] o);
  genvar logic;
  generate
    for (logic = 0; logic < 2; logic = logic + 1) begin : g
      assign o[logic] = 1'b1;
    end
  endgenerate
endmodule
module m_label(output reg o);
  initial begin : logic
    o = 1'b1;
  end
endmodule
