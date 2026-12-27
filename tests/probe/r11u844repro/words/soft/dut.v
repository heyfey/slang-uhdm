module m_net(output o);
  wire soft;
  assign soft = 1'b1;
  assign o = soft;
endmodule
module m_var(output reg o);
  reg soft;
  initial begin
    soft = 1'b0;
    o = soft;
  end
endmodule
module m_port(input soft, output o);
  assign o = soft;
endmodule
module m_param(output [3:0] o);
  parameter soft = 4'd3;
  assign o = soft;
endmodule
module sub(output o);
  assign o = 1'b1;
endmodule
module m_inst(output o);
  sub soft(.o(o));
endmodule
module soft(output o);
  assign o = 1'b1;
endmodule
module m_module(output o);
  soft u(.o(o));
endmodule
module m_func(output o);
  function soft;
    input a;
    soft = a;
  endfunction
  assign o = soft(1'b1);
endmodule
module m_task(output reg o);
  task soft;
    output x;
    x = 1'b1;
  endtask
  initial soft(o);
endmodule
module m_genvar(output [1:0] o);
  genvar soft;
  generate
    for (soft = 0; soft < 2; soft = soft + 1) begin : g
      assign o[soft] = 1'b1;
    end
  endgenerate
endmodule
module m_label(output reg o);
  initial begin : soft
    o = 1'b1;
  end
endmodule
