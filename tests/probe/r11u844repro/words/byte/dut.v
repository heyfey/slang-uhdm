module m_net(output o);
  wire byte;
  assign byte = 1'b1;
  assign o = byte;
endmodule
module m_var(output reg o);
  reg byte;
  initial begin
    byte = 1'b0;
    o = byte;
  end
endmodule
module m_port(input byte, output o);
  assign o = byte;
endmodule
module m_param(output [3:0] o);
  parameter byte = 4'd3;
  assign o = byte;
endmodule
module sub(output o);
  assign o = 1'b1;
endmodule
module m_inst(output o);
  sub byte(.o(o));
endmodule
module byte(output o);
  assign o = 1'b1;
endmodule
module m_module(output o);
  byte u(.o(o));
endmodule
module m_func(output o);
  function byte;
    input a;
    byte = a;
  endfunction
  assign o = byte(1'b1);
endmodule
module m_task(output reg o);
  task byte;
    output x;
    x = 1'b1;
  endtask
  initial byte(o);
endmodule
module m_genvar(output [1:0] o);
  genvar byte;
  generate
    for (byte = 0; byte < 2; byte = byte + 1) begin : g
      assign o[byte] = 1'b1;
    end
  endgenerate
endmodule
module m_label(output reg o);
  initial begin : byte
    o = 1'b1;
  end
endmodule
