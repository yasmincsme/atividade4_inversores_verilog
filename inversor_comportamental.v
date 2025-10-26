//iverilog inversor_comportamental.v -o build/b.out
//vvp build/b.out

module inversor_comportamental (
    output b,
    input a
);

    assign b = ~a;

endmodule