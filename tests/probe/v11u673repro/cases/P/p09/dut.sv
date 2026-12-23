module top(output int r);
  initial begin
    r = 0;
    case (type(int))
      type(int):
        case (type(logic))
          type(bit), type(logic): r = 1;
          default: r = 2;
        endcase
      default: ;
    endcase
    while (type(int) != type(int)) r = r + 1;
    assert (type(int) == type(int));
  end
endmodule
