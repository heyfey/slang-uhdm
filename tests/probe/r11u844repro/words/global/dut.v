module m_net(output o);
  wire global;
  assign global = 1'b1;
  assign o = global;
endmodule
module m_var(output reg o);
  reg global;
  initial begin
    global = 1'b0;
    o = global;
  end
endmodule
module m_port(input global, output o);
  assign o = global;
endmodule
module m_param(output [3:0] o);
  parameter global = 4'd3;
  assign o = global;
endmodule
module sub(output o);
  assign o = 1'b1;
endmodule
module m_inst(output o);
  sub global(.o(o));
endmodule
module global(output o);
  assign o = 1'b1;
endmodule
module m_module(output o);
  global u(.o(o));
endmodule
module m_func(output o);
  function global;
    input a;
    global = a;
  endfunction
  assign o = global(1'b1);
endmodule
module m_task(output reg o);
  task global;
    output x;
    x = 1'b1;
  endtask
  initial global(o);
endmodule
module m_genvar(output [1:0] o);
  genvar global;
  generate
    for (global = 0; global < 2; global = global + 1) begin : g
      assign o[global] = 1'b1;
    end
  endgenerate
endmodule
module m_label(output reg o);
  initial begin : global
    o = 1'b1;
  end
endmodule
