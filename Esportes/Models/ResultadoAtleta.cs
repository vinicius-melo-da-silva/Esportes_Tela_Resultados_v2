namespace Esportes.Models
{
    public class ResultadoAtleta
    {
        public int CodAtletaRes { get; set; }
        public int CodAtleta { get; set; }
        public int CodProva { get; set; }
        public int Edicao { get; set; }
        public string Resultado { get; set; }
        public string Medalha { get; set; }
        public string NomeAtleta { get; set; }
        public string NomeProva { get; set; }
        public string AnoEdicao { get; set; }
    }
}
