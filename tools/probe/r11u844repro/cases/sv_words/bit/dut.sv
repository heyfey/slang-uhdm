module m_net(output o);
  wire bit;
  assign bit = 1'b1;
  assign o = bit;
endmodule
module m_var(output reg o);
  reg bit;
  initial begin
    bit = 1'b0;
    o = bit;
  end
endmodule
module m_port(input bit, output o);
  assign o = bit;
endmodule
module m_param(output [3:0] o);
  parameter bit = 4'd3;
  assign o = bit;
endmodule
module sub(output o);
  assign o = 1'b1;
endmodule
module m_inst(output o);
  sub bit(.o(o));
endmodule
module bit(output o);
  assign o = 1'b1;
endmodule
module m_module(output o);
  bit u(.o(o));
endmodule
module m_func(output o);
  function bit;
    input a;
    bit = a;
  endfunction
  assign o = bit(1'b1);
endmodule
module m_task(output reg o);
  task bit;
    output x;
    x = 1'b1;
  endtask
  initial bit(o);
endmodule
module m_genvar(output [1:0] o);
  genvar bit;
  generate
    for (bit = 0; bit < 2; bit = bit + 1) begin : g
      assign o[bit] = 1'b1;
    end
  endgenerate
endmodule
module m_label(output reg o);
  initial begin : bit
    o = 1'b1;
  end
endmodule
