//iverilog inversor_estrutural.v -o build/a.out
//vvp build/a.out

module inversor_estrutural (
    output b,
    input a
);

    not inv(b, a);

endmodule