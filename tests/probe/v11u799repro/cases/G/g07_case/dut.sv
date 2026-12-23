localparam AW = 16;
localparam [AW:0] MAP = {AW};
localparam UM = {4'd1};
module leaf(); endmodule
module top();
  parameter D = MAP;
  case (D)
    17'd16: begin : a
      leaf u();
    end
    default: begin : b
      leaf v();
    end
  endcase
endmodule
